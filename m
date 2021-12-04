From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow configuring root as the owner of acme certificate files
Date: Sat, 04 Dec 2021 19:02:46 +0000
Message-ID: <140709.c986077169@nixpkgs.nixlore.dev>
In-Reply-To: <140709@nixpkgs.nixlore.dev>
References: <140709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140709#issuecomment-986077169
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a `useRoot` option wasn't too bad in the end. I added a test for it too, and I put a big warning against it on the option's description :) It really is better to use LoadCredential as described in https://github.com/NixOS/nixpkgs/issues/101389#issuecomment-841704851 and I have added such steps to the manual now.
