From: "JosephLucas" <JosephLucas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensmtpd: missing makemap binary
Date: Fri, 06 Aug 2021 14:02:48 +0000
Message-ID: <100419.c894282703@nixpkgs.nixlore.dev>
In-Reply-To: <100419@nixpkgs.nixlore.dev>
References: <100419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100419#issuecomment-894282703
X-GitHub-Login: JosephLucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the source I guess. it's very last version today should be ftp://ftp.sendmail.org/pub/sendmail/sendmail.8.16.1.tar.gz
The reference page seems to be https://www.proofpoint.com/us/products/email-protection/open-source-email-solution
In a [documentation](https://www.proofpoint.com/sites/default/files/sendmail_open_source_faqs_0.pdf
) here is what i read

> The program "makemap" is used to build the databases used by version 8 sendmail, for things like the UserDB, mailertables, etc....
>
>It is distributed as part of the basic operating system from some vendors, but source code for it is also included at the root level of the sendmail archive (at least, it is for sendmail 8.6.12 and 8.7.5, and presumably will continue to be as newer releases come out). However, it is not considered a "supported" part of version 8 sendmail. Just like the other source provided in the archive, the Makefile will likely need some tweaking for your specific site
