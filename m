From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: remove broken musl pam_exec patch
Date: Tue, 09 Feb 2021 03:22:17 +0000
Message-ID: <109906.c775630916@nixpkgs.nixlore.dev>
In-Reply-To: <109906@nixpkgs.nixlore.dev>
References: <109906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109906#issuecomment-775630916
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For more detail, `musl-fix-pam_exec.patch` was removed from Alpine Linux in https://git.alpinelinux.org/aports/commit/main/linux-pam?id=9ba93cf3f515b4f0b9b3802b84d42c4e436afe8b following the upstream fix in https://github.com/linux-pam/linux-pam/pull/90.

---

However, we also still have the other 2 patches in that Alpine removed:

    libpam-fix-build-with-eglibc-2.16.patch
    fix-compat.patch

in https://git.alpinelinux.org/aports/commit/main/linux-pam?id=9ba93cf3f515b4f0b9b3802b84d42c4e436afe8b

Shouldn't we remove those too?
