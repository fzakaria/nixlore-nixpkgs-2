From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swaylock isn't added to `/etc/pam.d` by default
Date: Sat, 30 Oct 2021 04:09:27 +0000
Message-ID: <143365.c955142006@nixpkgs.nixlore.dev>
In-Reply-To: <143365@nixpkgs.nixlore.dev>
References: <143365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143365#issuecomment-955142006
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any reason why `programs.swaylock.enable` isn't better? At least it's 1 line in one area, as opposed to have two lines: one in system packages and one in security.

From the perspective of someone who never worked with another package that needed `security.pam.services`, I had to search the Sway issues to see what could be causing it, and then try to grep for random terms that seemed relevant in this repository. (Maybe I'm just ignorant and using NixOS wrong)

But yeah, a note in the description would be more than welcome than the status quo.
