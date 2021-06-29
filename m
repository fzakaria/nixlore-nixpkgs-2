From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom: Install udev-rules file
Date: Tue, 29 Jun 2021 03:20:35 +0000
Message-ID: <128205.c870199502@nixpkgs.nixlore.dev>
In-Reply-To: <128205@nixpkgs.nixlore.dev>
References: <128205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128205#issuecomment-870199502
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't have a system-wide plugdev group by default, and I don't believe it makes sense to bulk insert devices into such a group.
