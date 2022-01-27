From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renderdoc: 1.17 -> 1.18
Date: Thu, 27 Jan 2022 21:55:06 +0000
Message-ID: <156921.c1023672830@nixpkgs.nixlore.dev>
In-Reply-To: <156921@nixpkgs.nixlore.dev>
References: <156921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156921#issuecomment-1023672830
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mainly because why not, it seems to fit the backporting criteria?
> Anything that does not cause user or downstream dependency regressions can be backported. This includes:
> ...
> * Version updates which include new functionality (but no breaking changes)

I'm not sure if mesa 22.0 will get backported but if it does, NOT updating renderdoc will render it partially unusable at that point as per renderdoc update notes:
> Upon installing a Vulkan 1.3 driver and creating a 1.3 Vulkan instance older versions of RenderDoc will be disabled automatically by the Vulkan loader, to prevent incompatibility problems. This release or newer will be required to debug Vulkan 1.3 applications, applications initialising Vulkan 1.2 or older can still be debugged by older versions of RenderDoc.

(Mesa 22.0 will have Vulkan 1.3 support in all major drivers)
