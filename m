From: "codifryed" <codifryed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Mon, 15 Jan 2024 18:19:11 +0000
Message-ID: <248972.c1892612412@nixpkgs.nixlore.dev>
In-Reply-To: <248972@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#issuecomment-1892612412
X-GitHub-Login: codifryed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you want to keep bumping this until there's a period with less-frequent patch-level updates? FWIW I have merge permissions now, and this has been working fine for the last few months. Let me know when you think it's ready. 🙂

What, you don't like regular updates? 😉 
Awesome news on the merge permissions. Yay! 🎉 

Explanation/Context:
One of the major challenges with software like this, as I'm sure you're probably aware, is the sheer number of hardware system variations that this software can support. One would think, that everything was all standardized and clear, but you'd be amazed at how much wiggle room there is from varying sources and sometimes each device. I think it's been functioning well for most people for quite some time, including myself. But there are some people & setups that haven't been so lucky. These quick patches right after the 1.0 release - which was a significant refactoring of both the front and backend - are to address some cases where it didn't work as it should with certain hardware setups. The majority of people I think haven't had many, if any, issues and there was quite extensive testing done before the release.
All of the actionable open issues have now been addressed, including those submitted and tested outside of GitLab, with the exception of your Desktop file issue which is planned for the next patch release. 😄  
If you'd prefer, we can wait for that one and then I'd say we're a go from my side.
