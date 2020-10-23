From: "nova-nowiz" <nova-nowiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Added out-of-date package reports to github templates
Date: Fri, 23 Oct 2020 07:27:26 +0000
Message-ID: <100482.c715063678@nixpkgs.nixlore.dev>
In-Reply-To: <100482@nixpkgs.nixlore.dev>
References: <100482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100482#issuecomment-715063678
X-GitHub-Login: nova-nowiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I found where to do the modification and it seems to be quite an easy one as well.
I will try making a PR on the search site tommorow as I might not have enough time today.
I will ping this PR when doing so.

@jtojnar I have some questions about the pre-filling of issues using urls:
Is there more documentation on using urls for making prefilled issues?
Would it be possible to use the template and fill it?
Would it be possible to assign a label automatically when using a url?

EDIT:
I spoke a bit too fast and found unofficial documentation here:
https://eric.blog/2016/01/08/prefilling-github-issues/
The answer to all the above questions is "yes"
[https://github.com/NixOS/nixpkgs/issues/new?assignees=&labels=9.needs%3A+package+(update)&template=out_of_date_package_report.md&title=Package%20out%20of%20date](https://github.com/NixOS/nixpkgs/issues/new?assignees=&labels=9.needs%3A+package+(update)&template=out_of_date_package_report.md&title=Package%20out%20of%20date)
This would work. I can assign automatically someone to it, do you want me to assign r-ryantm @ryantm or will it be done automatically?
Also, I would need this PR to be merge to make the other PR on the search site.
