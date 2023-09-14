From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-rs: check that system libwebp was linked
Date: Thu, 14 Sep 2023 01:56:08 +0000
Message-ID: <254915.c1718628393@nixpkgs.nixlore.dev>
In-Reply-To: <254915@nixpkgs.nixlore.dev>
References: <254915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254915#issuecomment-1718628393
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Other dependencies can be added to the check as needed.

I meant the conditional would need to be adjusted to not bother with the webp plugin check and instead the tests in the installCheckPhase would need to be dynamically added based on selected plugins

But again that can be done if/when others are added, since I really don't care enough
