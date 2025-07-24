From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ue5: init at 5.0.1
Date: Thu, 24 Jul 2025 12:42:18 +0000
Message-ID: <170443.c3113328748@nixpkgs.nixlore.dev>
In-Reply-To: <170443@nixpkgs.nixlore.dev>
References: <170443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170443#issuecomment-3113328748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For buildDotnetModule we absolutely need a project file and its dependencies, there is no other way.

Can we convince the wrapping build tool to only give us the generated files? Then we could commit those and use them.
