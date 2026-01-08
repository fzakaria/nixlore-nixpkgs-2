From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support pluggable ethernet devices (avoid "Timed out while waiting for device")
Date: Thu, 08 Jan 2026 12:43:50 +0000
Message-ID: <154737.c3723710901@nixpkgs.nixlore.dev>
In-Reply-To: <154737@nixpkgs.nixlore.dev>
References: <154737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154737#issuecomment-3723710901
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've studied this problem and I think I have found a solution that doesn't require adding any new option: https://github.com/rnhmjoj/nixpkgs/commit/3f6704c14b6a5ecb2b36d0ebe48463bef99fba69

I run basically every networking test in Nixpkgs and everything is working as expected. I only need to figure out how to order `networking.localCommands` appropriately, then I will make a PR.
