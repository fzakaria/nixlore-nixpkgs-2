From: "clayt0nk" <clayt0nk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot download exodus
Date: Sat, 11 Nov 2023 23:41:03 +0000
Message-ID: <189292.c1806945060@nixpkgs.nixlore.dev>
In-Reply-To: <189292@nixpkgs.nixlore.dev>
References: <189292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189292#issuecomment-1806945060
X-GitHub-Login: clayt0nk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems something very similar is happening again:

```
trying https://downloads.exodus.com/releases/exodus-linux-x64-23.9.25.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:02:11 --:--:--     0
curl: (28) Failed to connect to downloads.exodus.com port 443 after 131816 ms: Couldn't connect to server
Warning: Problem : timeout. Will retry in 1 seconds. 3 retries left.
  0     0    0     0    0     0      0      0 --:--:--  0:02:10 --:--:--     0
curl: (28) Failed to connect to downloads.exodus.com port 443 after 130067 ms: Couldn't connect to server
Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (35) Recv failure: Connection reset by peer
error: cannot download exodus-linux-x64-23.9.25.zip from any mirror
```
```

$ wget https://downloads.exodus.com/releases/exodus-linux-x64-23.9.25.zip
--2023-11-12 07:35:55--  https://downloads.exodus.com/releases/exodus-linux-x64-23.9.25.zip
Loaded CA certificate '/etc/ssl/certs/ca-certificates.crt'
Resolving downloads.exodus.com (downloads.exodus.com)... 104.18.36.212, 172.64.151.44, 2606:4700:4400::ac40:972c, ...
Connecting to downloads.exodus.com (downloads.exodus.com)|104.18.36.212|:443... connected.
HTTP request sent, awaiting response... 403 Forbidden
2023-11-12 07:35:57 ERROR 403: Forbidden.
```
