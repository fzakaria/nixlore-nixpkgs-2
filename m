From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installer.luksroot test failing on master (sometimes)
Date: Sun, 31 Jan 2021 18:15:21 +0000
Message-ID: <111223.c770425239@nixpkgs.nixlore.dev>
In-Reply-To: <111223@nixpkgs.nixlore.dev>
References: <111223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111223#issuecomment-770425239
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well that's unfortunate. Though looking at `installer.nix` it looks like it shouldn't be a problem to move those variables into the function itself as they don't seem to be used by any other functions.
