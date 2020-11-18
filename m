From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: include the "unix" cargo feature if targetPlatform isUnix
Date: Wed, 18 Nov 2020 16:50:01 +0000
Message-ID: <104179.c729807832@nixpkgs.nixlore.dev>
In-Reply-To: <104179@nixpkgs.nixlore.dev>
References: <104179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104179#issuecomment-729807832
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For 0.11 you can remove this feature.

@Hoverbear Right. :) I've made an alternative suggestion for a tempfix here: d1f1a88c469dec7e89d7e92ae6c9db52a2a77e41. I'll let the reviewer decide which is best. With fetchpatch, we won't forget to cleanup, since the patch will fail when already applied.

*edit:* removed from the branch because, it doesn't seem to work. Let's stick with the temporary unix feature flag, unless someone else wants to investigate why my fetchpatch attempt doesn't work.
