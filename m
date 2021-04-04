From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Apache HTTPD module - structrured configuration
Date: Sun, 04 Apr 2021 12:31:01 +0000
Message-ID: <118437.r627533501@nixpkgs.nixlore.dev>
In-Reply-To: <118437@nixpkgs.nixlore.dev>
References: <118437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118437#pullrequestreview-627533501
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is ambitious. I'm sure @7c6f434c and @svanderburg will be at least slightly interested in this PR because they suggested someone could/should write this PR at the last nixcon. I expressed skepticism that this PR could work at all, and if it were to work that it wouldn't be an effective (as in a "better" solution than the current solution).

Can you expand on your motivation for this PR? What benefit does this approach bring over the current? Are there any perceived downsides in your opinion, and if so what are your thoughts on them? Do you currently use the existing module? Do you used apache on any other distros? Most people in the NixOS community use nginx and see apache as a dinosaur... do you have specific reasons for using apache and should we implement the same thing with nginx?

Since `configuration` is an array this doesn't add any flexibility over the current module so does everything boil down to a more structured configuration for the module and users of it? If so... why is that adding value over the current situation? Remember that this new approach adds a steep learning curve for the seasoned apache sysadmin.

Anyways... sorry for the brain dump but I'm very interested in better understanding the questions I've asked above.

Thanks!

😄
