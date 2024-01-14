From: "codifryed" <codifryed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Sun, 14 Jan 2024 22:30:38 +0000
Message-ID: <248972.c1891093223@nixpkgs.nixlore.dev>
In-Reply-To: <248972@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#issuecomment-1891093223
X-GitHub-Login: codifryed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think you could do that, or any differing opinions on that?
> 
> (Thanks for all the effort you guys are pouring into this software btw, and your persistence with this PR 💚)

Thanks @OPNA2608 for your suggestions and working that out. 🙏🏼 

I saw several ways that other packages had dealt with libappindicator, and I didn't understand at first why a runtime dependency needed that level of build-customization. Your wrapper solution looks like the best by far from what I've seen though. 

I'll apply your suggested changes and also try to move the build-ui stuff out into its own thing. Oh, and a patch update is coming as well.
