From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb attribute should refer to a newer version
Date: Sun, 08 May 2022 07:19:46 +0000
Message-ID: <155121.c1120365241@nixpkgs.nixlore.dev>
In-Reply-To: <155121@nixpkgs.nixlore.dev>
References: <155121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155121#issuecomment-1120365241
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I would use `knownVulnerabilities` to mark all EOL versions as insecure.
> 
> Nice! I will try to use #172009 as umbrella PR to all this Mongo issues.

Good idea. Looking at that PR I would probably not set the default to 5.0.x as this is licensed with the SSPL. I think the last versions licensed with the prior open source compliant AGPL are 4.0.3 and 4.1.4. see https://en.wikipedia.org/wiki/MongoDB#Licensing
