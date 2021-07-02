From: "nova-nowiz" <nova-nowiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some applications from kde or gnome don't work when installed
Date: Fri, 02 Jul 2021 09:07:06 +0000
Message-ID: <105052.c872844017@nixpkgs.nixlore.dev>
In-Reply-To: <105052@nixpkgs.nixlore.dev>
References: <105052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105052#issuecomment-872844017
X-GitHub-Login: nova-nowiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! I did a fresh (and fully reproducible to the user config files) install of NixOS on my system and hit the korganizer problem once more.
Apparently you have to install akonadi as well as akonadi-mime so in the system's packages so that the application doesn't crash on certain actions which really plagued my experience until now because I didn't know it was a documented issue #38887.
Would it be possible to have the same sort of wrapping for korganizer at a system's level as it needs certain dependencies?
And would it be possible to add the full dependencies to korganizer (or at least what can be made as a dependency) like akonadi?
I think it is a really confusing and frustrating problem that a lot of NixOS beginners face.
