From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrepl: 0.4.0 -> 0.5.0
Date: Mon, 10 Jan 2022 19:33:59 +0000
Message-ID: <154312.c1009274484@nixpkgs.nixlore.dev>
In-Reply-To: <154312@nixpkgs.nixlore.dev>
References: <154312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154312#issuecomment-1009274484
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wish there was a way to communicate potential issues to end users... This version contains a fix for encrypted dataset handling with placeholders, but it appears that it requires special consideration (https://zrepl.github.io/v0.5.0/configuration/sendrecvoptions.html#job-recv-options-placeholder).
