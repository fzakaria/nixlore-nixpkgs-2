From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] MoltenVK: init at 1.1.7
Date: Fri, 11 Feb 2022 16:02:48 +0000
Message-ID: <158534.c1036364916@nixpkgs.nixlore.dev>
In-Reply-To: <158534@nixpkgs.nixlore.dev>
References: <158534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158534#issuecomment-1036364916
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> glslang is now being tagged for every Vulkan SDK release. The rest will need to be improved upstream, ofc.

I checked the repository, but there’s no tag for the 1.3.204 SDK release, which is what MoltenVK needs according to the `ExternalRevisions` it has pinned. There is a tag that includes it: [11.8.0][release]. Maybe they will add one for the new SDK release itself. I don’t know.

[release]: https://github.com/KhronosGroup/glslang/commits/11.8.0
