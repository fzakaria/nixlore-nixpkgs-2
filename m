From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] MoltenVK: init at 1.1.7
Date: Fri, 11 Feb 2022 19:59:48 +0000
Message-ID: <158534.c1036572815@nixpkgs.nixlore.dev>
In-Reply-To: <158534@nixpkgs.nixlore.dev>
References: <158534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158534#issuecomment-1036572815
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is no 1.3.204 SDK release. The most recent SDK is 1.2.198.1. Maybe an earlier revision of MoltenVK targets that?

The MoltenVK [1.1.7 release][5] calls out that it’s for the Vulkan 1.3.204 SDK, and that’s the reason given in the [commit for bumping the dependencies][6]. The SDK itself was [announced][1] a couple of weeks ago. The [Vulkan-Headers][3] and [Vulkan-Tools][4] repos have both tagged releases for the new SDK (which, according to the [documentation][2], is actually 1.3.205 now).

[1]: https://www.khronos.org/news/press/vulkan-reduces-fragmentation-and-provides-roadmap-visibility-for-developers
[2]: https://khronos.org/registry/vulkan/specs/1.3/html/chap23.html
[3]: https://github.com/KhronosGroup/Vulkan-Headers
[4]: https://github.com/KhronosGroup/Vulkan-Tools
[5]: https://github.com/KhronosGroup/MoltenVK/releases/tag/v1.1.7
[6]: https://github.com/KhronosGroup/MoltenVK/commit/24ff2106d995d0425748a7b56d56102f642436d7
