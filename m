From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pytorch with vulkan support
Date: Fri, 21 Apr 2023 01:27:40 +0000
Message-ID: <226998.c1517129551@nixpkgs.nixlore.dev>
In-Reply-To: <226998@nixpkgs.nixlore.dev>
References: <226998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226998#issuecomment-1517129551
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the Vulkan backend is a prototype feature: https://pytorch.org/tutorials//prototype/vulkan_workflow.html.

Have you tried `torchWithRocm` for AMD cards or `torchWithCuda` for NVIDIA cards?
