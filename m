From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS always imports all modules
Date: Tue, 22 Jul 2025 06:55:40 +0000
Message-ID: <137168.c3101335603@nixpkgs.nixlore.dev>
In-Reply-To: <137168@nixpkgs.nixlore.dev>
References: <137168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137168#issuecomment-3101335603
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the low-effort-ness of this comment. Just throwing a thought that probably had occcurred to some of the people involved but nontheless: perhaps the module system could have some new strict mode in which

> a module that provides a definition for an option must either declare that option or import a module that declares that option
