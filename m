From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden: build from source
Date: Fri, 24 Feb 2023 04:33:14 +0000
Message-ID: <212712.c1442796869@nixpkgs.nixlore.dev>
In-Reply-To: <212712@nixpkgs.nixlore.dev>
References: <212712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212712#issuecomment-1442796869
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I’ve:

- Split out the gnome-keyring change to a separate commit
- Dropped the -bin drv (and thusly inlined things that were split out for sharing)
- Rebased off latest master
- Rebuilt and done quick testing of functionality
