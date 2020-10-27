From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add screen backend
Date: Tue, 27 Oct 2020 00:46:32 +0000
Message-ID: <90430.c716905403@nixpkgs.nixlore.dev>
In-Reply-To: <90430@nixpkgs.nixlore.dev>
References: <90430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90430#issuecomment-716905403
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

byobu has `po` files but does not compile them? Looking at the `.deb` it doesn't have the `po` files either...
The `rpm` version has it though, so I will copy the logic from it.

Update: Verified that gettext worked with `LANGUAGE=fr byobu-config`
