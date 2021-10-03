From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwin: unwrap executable name for resource name
Date: Sun, 03 Oct 2021 16:55:54 +0000
Message-ID: <139459.rc720856217@nixpkgs.nixlore.dev>
In-Reply-To: <139459.patch.60679c15e319@nixpkgs.nixlore.dev>
References: <139459@nixpkgs.nixlore.dev> <139459.patch.60679c15e319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139459#discussion_r720856217
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kwin/0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch b/pkgs/desktops/plasma-5/kwin/0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch
> @@ -8,22 +8,32 @@ Because it's completely bypassing argv0! This looks at the executable
> [...]
>  ---
> - src/service_utils.h | 28 +++++++++++++++++++++++++++-
> - 1 file changed, 27 insertions(+), 1 deletion(-)
> + src/nixos_utils.h     | 41 +++++++++++++++++++++++++++++++++++++++++
> + src/service_utils.h   |  4 +++-
> + src/waylandclient.cpp |  5 ++++-
> + 3 files changed, 48 insertions(+), 2 deletions(-)
> + create mode 100644 src/nixos_utils.h

```suggestion
```
