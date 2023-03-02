From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot_4: provide better version information
Date: Thu, 02 Mar 2023 00:36:46 +0000
Message-ID: <215829.c1451097410@nixpkgs.nixlore.dev>
In-Reply-To: <215829@nixpkgs.nixlore.dev>
References: <215829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215829#issuecomment-1451097410
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated PR after #219029 was merged. The fact that Godot is now stable simplified the changes.

Slight change of plans, now using `leaveDotGit = true` because I don't know how to find the path to the downloaded tar file and because it is probably more robust than using `git get-tar-commit-id`.

Tested with `godot --version`, by looking at the UI in the project selection (top right), the "About Godot" window, and via [`Engine.get_version_info()`][1]. All parts of the version info seem to be present and look correct.

[1]: https://docs.godotengine.org/en/stable/classes/class_engine.html#class-engine-method-get-version-info
