From: "nova-nowiz" <nova-nowiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Added out-of-date package reports to github templates
Date: Wed, 21 Oct 2020 21:54:11 +0000
Message-ID: <100482.rc509733184@nixpkgs.nixlore.dev>
In-Reply-To: <100482.rc509195866@nixpkgs.nixlore.dev>
References: <100482@nixpkgs.nixlore.dev> <100482.rc509195866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100482#discussion_r509733184
X-GitHub-Login: nova-nowiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/out_of_date_package_report.md b/.github/ISSUE_TEMPLATE/out_of_date_package_report.md
> @@ -0,0 +1,48 @@
> [...]
> +
> +
> +
> +<!--
> +You can use the "Go to file" functionality on github to find the package
> +Then you can go to the history for this package
> +Find the latest "package_name: old_version -> new_version" commit
> +The "new_version" is the the current version of the package

Hi! I took as an example pharo.
It has no version on the search website and the version for the pharo launcher is a date and (I don't think, I'm going to check tommorow) not an official version number like 5, 6 etc like on the actual commit.

Also, for a package like discord, having the wrong version means having no discord app for a few hours. If the PR of the new version of discord is added fast as it should be, an out-of-date issue will more than surely be raised if the person doesn't check the master branch even if hydra takes two or less hours.

I thought taking the path where there is less risk of raising issues might be better, however I understand the fact that it's way easier to check the version number for the package on the site :/

It would be good if we could search the master branch on the site, it would be really usefull. If this were the case, I would a 100% use this method.

Such a feature could also actually be pretty good outside of this issue. Should I make another issue on this subject?
