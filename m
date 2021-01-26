From: "b123400" <b123400@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pleroma-otp: init at 2.2.2
Date: Tue, 26 Jan 2021 13:04:33 +0000
Message-ID: <103138.c767528291@nixpkgs.nixlore.dev>
In-Reply-To: <103138@nixpkgs.nixlore.dev>
References: <103138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103138#issuecomment-767528291
X-GitHub-Login: b123400
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I just tried to build with the files and got an interesting error

```
building '/nix/store/mq7iw7yjpqqbs6pxihcqmx5jdzdc7gm7-download.drv'...

trying https://git.pleroma.social/pleroma/pleroma/-/jobs/175284/artifacts/download
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 55.9M  100 55.9M    0     0   9.7M      0  0:00:05  0:00:05 --:--:-- 12.4M
hash mismatch in fixed-output derivation '/nix/store/wivbhgbr5l9izc9nm13dch4b2qg7wk75-download':
  wanted: sha256:0z93qvyda5kh794svk00pgbzhm5pv663rjkzkwwb6sfk7f9287ir
  got:    sha256:1c6l04gga9iigm249ywwcrjg6wzy8iiid652mws3j9dnl71w2sim
```

nix-prefetch-url gives the same result:

```
# nix-prefetch-url https://git.pleroma.social/pleroma/pleroma/-/jobs/175284/artifacts/download
[55.9 MiB DL]
path is '/nix/store/wivbhgbr5l9izc9nm13dch4b2qg7wk75-download'
1c6l04gga9iigm249ywwcrjg6wzy8iiid652mws3j9dnl71w2sim
```

Can you confirm?
