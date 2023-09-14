From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-rs: check that system libwebp was linked
Date: Thu, 14 Sep 2023 01:50:45 +0000
Message-ID: <254915.r1625691868@nixpkgs.nixlore.dev>
In-Reply-To: <254915@nixpkgs.nixlore.dev>
References: <254915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254915#pullrequestreview-1625691868
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

So yeah I'm fine with this as-is then. Are you considering this a permanent change?

If so, `libwebp` might not be the only one we do this for if other serious vulns come out, so the `installCheck` would need to be updated to accomodate. But that can be done if/when that occurs, so I don't think it's a blocker here

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
