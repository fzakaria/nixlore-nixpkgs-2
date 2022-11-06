From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] endeavour: 42.0 -> 43.0
Date: Sun, 06 Nov 2022 09:23:36 +0000
Message-ID: <199591.c1304755272@nixpkgs.nixlore.dev>
In-Reply-To: <199591@nixpkgs.nixlore.dev>
References: <199591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199591#issuecomment-1304755272
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [project: Refactoring and cleaning up](https://gitlab.gnome.org/World/Endeavour/-/commit/2de8ab85a15136141ce01ab148970c9559af05a1) removes the background plugin and the todoist plugin, you can try remove `libportal-gtk4`, `librest` and `json-glib` and see if it still builds.
- Since upstream no longer prefixed the rev with `v`, we can update the update script accordingly.
