From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-bad: remove opencv to improve build time
Date: Thu, 08 Jun 2023 22:33:00 +0000
Message-ID: <235481.r1470856627@nixpkgs.nixlore.dev>
In-Reply-To: <235481@nixpkgs.nixlore.dev>
References: <235481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235481#pullrequestreview-1470856627
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change looks good to me!

I tested this locally with and without `opencvSupport` set on both x86_64-linux and cross to aarch64-linux. I also did a quick build on aarch64-darwin

I noticed this is in the CUDA team backlog, so is this waiting on something from the CUDA team or should I just go ahead and merge this? (as far as I'm concerned this is ready to merge pending ofborg)

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
