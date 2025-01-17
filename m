From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Fri, 17 Jan 2025 09:00:15 +0000
Message-ID: <225743.c2597743916@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2597743916
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @immae note that your laptop is listed in deGoede's blog post as work in progress for the upstreamed driver

Right (I didn’t see when I first read the blogpost, and I don’t have the skills to understand the bugtracker discussions :) ). But as far as I am concerned (contrary to @guibou  above) it used to work perfectly for a few months, so for me it was more a regression than a "work in progress" :) .

>  in particular wake from sleep does not work anymore.

Yes same in XPS 9315, that’s why I had to revert to kernel 6.6 (reverting might help you too. I guess in your case you’ll need to make a choice between having a ~working camera and waking from sleep though)
