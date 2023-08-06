From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode/vscodium: Random crashes
Date: Sun, 06 Aug 2023 21:38:07 +0000
Message-ID: <237978.c1666973510@nixpkgs.nixlore.dev>
In-Reply-To: <237978@nixpkgs.nixlore.dev>
References: <237978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237978#issuecomment-1666973510
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might want to wrap the vscode package with symlinkJoin + wrapProgram instead.

I recently made a small framework for wrapping packages, that also fixes the .desktop files: https://github.com/viperML/wrapper-manager
