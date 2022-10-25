From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bottles: 2022.5.28-trento-3 -> 2022.10.14.1
Date: Tue, 25 Oct 2022 07:15:45 +0000
Message-ID: <196817.rc1004091302@nixpkgs.nixlore.dev>
In-Reply-To: <196817.patch.d155128b531a@nixpkgs.nixlore.dev>
References: <196817@nixpkgs.nixlore.dev> <196817.patch.d155128b531a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196817#discussion_r1004091302
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/vulkan_icd.patch b/pkgs/applications/misc/bottles/vulkan_icd.patch
> @@ -0,0 +1,17 @@
> [...]
> + class VulkanUtils:
> +     __vk_icd_dirs = [
> +-        "/usr/share/vulkan",
> +-        "/etc/vulkan",
> +-        "/usr/local/share/vulkan",
> +-        "/usr/local/etc/vulkan"
> ++        "/run/opengl-driver/share/vulkan/",
> ++        "/run/opengl-driver-32/share/vulkan/",

Just a question, we do not have a equivalent to `/etc/vulkan`?
