From: "svrana" <svrana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] standardnotes: 3.3.3 -> 3.5.11
Date: Wed, 09 Dec 2020 16:34:48 +0000
Message-ID: <106392.c741891095@nixpkgs.nixlore.dev>
In-Reply-To: <106392@nixpkgs.nixlore.dev>
References: <106392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106392#issuecomment-741891095
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that resolves the error, thanks @tasmo!

When starting this new version I was told I needed to grant standardnotes access to the system keyring (libsecret) and provided some steps that weren't very helpful without a 'software store' or the 'snap' command, i.e., `snap connect standard-notes:password-manager-service`. I'll probably just store unencrypted which is also an option as I'm not sure how to give it permission. Doesn't sound like it would be safe to provide that permission by default even if there was a way, but would be curious how to enable that so as not to have passwords in plaintext.
