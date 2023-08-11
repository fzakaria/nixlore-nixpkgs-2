From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enable lxd socket and not service
Date: Fri, 11 Aug 2023 13:27:01 +0000
Message-ID: <207048.c1674794867@nixpkgs.nixlore.dev>
In-Reply-To: <207048@nixpkgs.nixlore.dev>
References: <207048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207048#issuecomment-1674794867
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only other service I’ve seen that does something like this is sshd. That’s a service that runs everywhere though so more people care about reducing its resource use.

If you’d like to PR updating the module to accept a similar option, I’ll review it. But it’ll be more code than the workaround and may not be used by anybody else. :)
