From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsm-client: 8.1.17.0 -> 8.1.17.2 (security update)
Date: Sat, 25 Mar 2023 11:33:48 +0000
Message-ID: <222073.c1483800986@nixpkgs.nixlore.dev>
In-Reply-To: <222073@nixpkgs.nixlore.dev>
References: <222073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222073#issuecomment-1483800986
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the upgrade from 8.1.15.2 -> 8.1.17.2 [suitable for stable](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#criteria-for-backporting-changes)?
> 
> I'm not familiar with their version numbering schemes but it seems to be to sort of 2 major releases.

I also don't really know about a scheme that is used for their version numbers.  From looking at the APARs (release notes), it seems they only fixed small bugs in both updates.  I cannot guarantee that the new version won't break anything in certain edge cases (but that's never guaranteed even with security patches).  In my use cases of the software, I haven't seen any change in behaviour in any of the updates in question.

Unfortunatelly, I cannot test it with a real TSM server until approx. the end of next week.  But I have yet to see a TSM update that makes the automated tests pass but fails in production.

I guess that #223052 falls under the "Security update" rule for backports and is better for users than leaving them with known vulnerabilities.
