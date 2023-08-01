From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nhost: init at 1.5.2
Date: Tue, 01 Aug 2023 15:25:56 +0000
Message-ID: <246506.c1660555997@nixpkgs.nixlore.dev>
In-Reply-To: <246506@nixpkgs.nixlore.dev>
References: <246506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246506#issuecomment-1660555997
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As ofborg says:

```
trace: maintainer andreasfelix (line 974) should be listed after andir, not after andr-ec (line 968)
error: assertion '(errors == 0)' failed
```
There also seems to be an issue with a newline.

Ideally, I think it would be best to squash all these commits into a single commit `nhost: init at 1.5.2`, but then if that builds this should be ready!
