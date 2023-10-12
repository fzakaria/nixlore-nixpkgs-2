From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] floorp: init at 11.5.0
Date: Thu, 12 Oct 2023 22:11:10 +0000
Message-ID: <260246.c1760443601@nixpkgs.nixlore.dev>
In-Reply-To: <260246@nixpkgs.nixlore.dev>
References: <260246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260246#issuecomment-1760443601
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that submitting a browser, a very sensitive program, incurs a certain maintenance cost. Building Firefox from source takes roughly an hour even on a beefy machine. And floorp seems to do multiple releases per month.

Yeah, this shouldn't be _that_ much of a problem for me - I luckily got a beefy work station, a fresh build of floorp takes <30min here for me.

> When there are security issues they should be fixed in a timely manner (<7 days) within nixpkgs. When we fall behind on maintenance we leave our users exposed. We require that browser updates are backported to the stable release branch.

I understand. I've already read up on the backporting guide in `CONTRIBUTING.md` and looked at some PRs marked for backporting.

I am also currently in contact with them if there are any (possibly limited to package maintainers & co) proper announcement channels, such as a mailing list.
For now, I'm subscribed to the RSS feed of their [release announcement blog](https://blog.ablaze.one/category/ablaze/ablaze-project/floorp/) and watching GitHub any releases.
Edit: after consulting with them, their release blog & GitHub release page are the earliest sites of announcement. To that's settled I guess.

Providing security fixes timely should then be of no problem - if the security fixes do get properly announced, that is, of course. But from a cursory glance at the history of release announcements, this seems to be the case. (E.g. the most recent one, 11.4.1; which was released solely because of CVE-2023-5217).

Happy to discuss this further as needed, I'm still mostly new to this aspect of package maintenance.

Lastly, one issue that I still have to figure out is that `floorp --version` still reports Mozilla as vendor.
```
$ ./result/bin/floorp --version
Mozilla Floorp 11.4.1
```
For above reason, I would leave this open for a bit, to also see if there is interest from other people too, maybe even signing up for co-maintaining. I'm committed, but one can also never know what life suddenly brings.
