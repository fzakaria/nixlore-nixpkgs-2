From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome: Remove old aliases
Date: Sun, 30 Jan 2022 14:08:59 +0000
Message-ID: <154834.c1025151518@nixpkgs.nixlore.dev>
In-Reply-To: <154834@nixpkgs.nixlore.dev>
References: <154834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154834#issuecomment-1025151518
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change was pretty painful since replacing the aliases by errors (instead of removing them entirely) unnecessarily broke `with gnome3; [ ... ]`.
