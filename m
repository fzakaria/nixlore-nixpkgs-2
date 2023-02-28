From: "Antiz96" <Antiz96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workbench: init at 43.3
Date: Tue, 28 Feb 2023 00:07:16 +0000
Message-ID: <208866.c1447313560@nixpkgs.nixlore.dev>
In-Reply-To: <208866@nixpkgs.nixlore.dev>
References: <208866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208866#issuecomment-1447313560
X-GitHub-Login: Antiz96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > While we get the initial concern, workbench is a free software licensed under the GPL license. According to that, there's not much we (nor you) can do to prevent people redistributing workbench as they please.
> 
> I am aware of Workbench license and its conditions. This isn't a licensing issue.
> 
> Who is "we"? Just like with aur - my request is directed at the packager.
> 
"We" refers as ArchLinux trusted users (AUR moderators). AUR requests (deletion/merge/orphan) are directed to us for a review and an eventual acceptance. If you wish to contact the packager, you can do so by leaving a comment on the associated AUR page or sending them an email.
About the "licencing issue" part, what I meant is that the `workbench-git` AUR package does not go against AUR submission guidelines nor upstream license, so there's not much we (AUR moderators) can do regarding the deletion request.

> > We can only assume that people read the related warning on the upstream repo before installing workbench from the AUR.
> 
> If packagers don't – it's hard to assume users will.
> 
They are expected to though. For what it's worth, AUR packages are not officially supported by Arch *and, most of the time, neither by upstream developers*. As stated officially in the AUR' Arch wiki page, AUR users should be aware that they are using AUR packages at their own risks and are thus implicitly expected to read upstream documentation for such eventual warnings.
However, we (AUR moderators) cannot prevent users from submitting PKGBUILDs/packages to the AUR unless they do not respect the AUR submission guidelines or the upstream license (which is not the case here). 

> ---
> 
> Side note: Let's please not turn this into a drama/crusade :pray: 
> 
> This is a very practical request that has the best interests of users in mind. 
> 
My sole intention here is to help regarding the current situation :)

TLDR: People are expected to read upstream documentation before installing software so they should be aware of the potential risks of running `workbench` outside of a sandbox. Regarding the AUR specifically, they should also be aware that AUR packages are not officially supported.
If you really want to prevent users from packaging/using `workbench` outside of a sandbox, I assume you have to prevent it either via the license or technically within the software (error/exit if not run inside a sandbox). As of now, since the `workbench` AUR package respects the submission guidelines as well as the `workbench` GPL license, there's not much we can do from a moderation point of view (despite your legit warning, unfortunately).  
  
EDIT: Sorry for going a bit off-topic with this MR... @sonnyp we can discuss this further somewhere else if you want to.
EDIT2: Since the maintainer of the `workbench-git` AUR package themself made another [deletion request](https://lists.archlinux.org/archives/list/aur-requests@lists.archlinux.org/thread/A4XMUTUCUGFJ6KGGL6CTCBCBJVVHTYWA/) regarding the sandbox warning, I deleted the package :wink:
However, the above is still true, as of now we (AUR moderators) can't prevent someone else to re-submit it in the future unfortunately :/
