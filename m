From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Tue, 08 Feb 2022 16:26:31 +0000
Message-ID: <143134.c1032810637@nixpkgs.nixlore.dev>
In-Reply-To: <143134@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#issuecomment-1032810637
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I'd rather leave backup out of the scope for this initial PR, so this can be used by many people soon.

The one priority I currently have left is improving the test: I'd like to test the kanidm client interaction with the server and the PAM/NSS integration. Testing LDAP integration and maybe even OIDC would be nice too.
