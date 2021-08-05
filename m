From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] discourseAllPlugins: init discourse-checklist, discourse-data-explorer, discourse-migratepassword
Date: Thu, 05 Aug 2021 17:18:28 +0000
Message-ID: <132470.c893638155@nixpkgs.nixlore.dev>
In-Reply-To: <132470@nixpkgs.nixlore.dev>
References: <132470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132470#issuecomment-893638155
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dpausp Thanks for the review! I updated the update.py script to include the missing plugins. I couldn't easily test the updater though because it makes use of the experimental nix CLI and some changes in that latest nix version have broken it.

edit: or maybe it might be because I have flakes enabled.
