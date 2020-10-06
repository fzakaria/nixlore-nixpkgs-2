From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 93: podman-1.8.0: 1 advisory [6.5]
Date: Tue, 06 Oct 2020 19:24:02 +0000
Message-ID: <99829.c704502258@nixpkgs.nixlore.dev>
In-Reply-To: <99829@nixpkgs.nixlore.dev>
References: <99829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99829#issuecomment-704502258
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the podman release notes, this CVE is fixed with version 2.1.0 only:

https://github.com/containers/podman/releases/tag/v2.1.0

> This release resolves CVE-2020-14370, in which environment variables could be leaked between containers created using the Varlink API.

So, all versions before 2.1.0 need to be patched.

edit: It seems the corresponding patch from 2.1.0 https://github.com/containers/podman/commit/a7e864e6e7de894d4edde4fff00e53dc6a0b5074 was indeed backported as https://github.com/containers/podman/commit/23348e7f313a570c513772a88db7f2741c8242ba and no action needs to be taken for 2.0.6 / release-20.09.
