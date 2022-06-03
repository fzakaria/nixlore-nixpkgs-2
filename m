From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/asf: fix home directory permissions, for real
Date: Fri, 03 Jun 2022 21:56:06 +0000
Message-ID: <176133.c1146391742@nixpkgs.nixlore.dev>
In-Reply-To: <176133@nixpkgs.nixlore.dev>
References: <176133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176133#issuecomment-1146391742
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only just finished compiling your first PR.. and the service failed with `touch config/bot: permission denied` (paraphrased).
Is that what reverting the commit fixes?
I don't think this module has many users either way, pushing something breaking (for a much better module in the long term) shouldn't be the end of the world
