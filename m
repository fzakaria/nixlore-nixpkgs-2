From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a flag to services for wrapping them with rr
Date: Tue, 13 Oct 2020 20:30:15 +0000
Message-ID: <100443.c707991229@nixpkgs.nixlore.dev>
In-Reply-To: <100443@nixpkgs.nixlore.dev>
References: <100443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100443#issuecomment-707991229
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if it might be a bit awkward needing to rebuild (or at least use extra-container) to enable or disable the recording wrapper, maybe another approach to include would be to generate both a wrapped and unwrapped service and then start the appropriate one with systemctl?
