From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: Backport fixes to fix regression in nautilus, mutter
Date: Mon, 22 May 2023 05:44:10 +0000
Message-ID: <233345.c1556570702@nixpkgs.nixlore.dev>
In-Reply-To: <233345@nixpkgs.nixlore.dev>
References: <233345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233345#issuecomment-1556570702
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/233345#issuecomment-1556558454 I used budgie and mate-terminal to do the testing because in mutter 44 X11 SSD titlebars run as separate GTK4 processes so this should be affected, well I learnt the story from Pantheon [when "some GTK3 apps has weird titlebars and the fix is on GTK4 stylesheet"](//github.com/elementary/gala/pull/1570#issuecomment-1504888845).

cc @FedericoSchonborn probably you will be interested in this
