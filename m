From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolbox: init at 0.0.99
Date: Fri, 22 Jan 2021 23:02:18 +0000
Message-ID: <110473.c765733992@nixpkgs.nixlore.dev>
In-Reply-To: <110473@nixpkgs.nixlore.dev>
References: <110473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110473#issuecomment-765733992
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I update my container using `dnf upgrade -y` network stops to work to root.  I'm using systemd-resolved maybe that it's because it's working in your system @mjlbach  and not in mine without my patch. Also, if I run resolvectl with sudo inside the container it shows this errror:

```
$ sudo resolvectl 
Failed to get global data: Transport endpoint is not connected
```

Without sudo it works correctly.
