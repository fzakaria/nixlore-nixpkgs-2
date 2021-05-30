From: "Djelibeybi" <Djelibeybi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] oci-image: init scripts to build and upload image
Date: Sun, 30 May 2021 01:24:50 +0000
Message-ID: <119856.c850923986@nixpkgs.nixlore.dev>
In-Reply-To: <119856@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856#issuecomment-850923986
X-GitHub-Login: Djelibeybi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey folks, I just replied to @samueldr (I assume, based on the avatar) over on the Oracle Cloud forum. I'm a member of the Oracle Cloud Developer Adoption team as well as one of Oracle's GitHub admins. I'm more than happy to be your official tour guide to OCI and make sure you have the right tools and contacts to get NixOS published to our Marketplace.

The first thing I'll mention is that upgrading your free trial account to pay-as-you-go is (ironically) one of the requirements to activate the Always Free resources, which will then increase your custom image count back up to 25. You will not be charged for any resources that qualify for Always Free, and those that do will have an "Always Free" tag visible in the Console.

I was also an Oracle Linux product manager for over a decade prior to joining the OCI developer adoption team, so I know how the Oracle Linux images are built (hint: we use Packer. A lot) and published. I can also work as the interface between the NixOS Foundation and our Linux engineers, particularly if you're interested in merging some of the GCC optimizations for the Ampere A1/Neoverse-N1 platform that have still not been merged upstream.
