From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: 2021-02-11T08-23-43Z -> 2021-02-14T04-01-33Z
Date: Tue, 16 Feb 2021 13:14:06 +0000
Message-ID: <113279.r591210572@nixpkgs.nixlore.dev>
In-Reply-To: <113279@nixpkgs.nixlore.dev>
References: <113279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113279#pullrequestreview-591210572
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/113279#issuecomment-779826748)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-113279]$ ./results/minio/bin/minio -v
minio version RELEASE.2021-02-14T04-01-33Z
...ew/pr-113279]$ ./results/minio/bin/minio server .

┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓
┃ You are running an older version of MinIO released a long while ago ┃
┃ Update: Run `mc admin update`                                       ┃
┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛

Endpoint: http://192.168.1.12:9000  http://169.254.34.117:9000  http://127.0.0.1:9000 
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
