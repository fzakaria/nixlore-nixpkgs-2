From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.volume-mixer: add override to fix extension
Date: Wed, 12 Jan 2022 13:53:02 +0000
Message-ID: <154692.r850508463@nixpkgs.nixlore.dev>
In-Reply-To: <154692@nixpkgs.nixlore.dev>
References: <154692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154692#pullrequestreview-850508463
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not tested yet, but the changes look sane to me. I wonder though, whether this is crossing the line where a patch would be preferable over substitution. This would be a first, and I haven't thought about where to put the patches yet. Maybe put it at the top level with the extension ID as file name?
