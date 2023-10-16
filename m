From: "plarpoon" <plarpoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: naming issues: dotnet-sdk dotnet-runtime dotnet-aspnetcore
Date: Mon, 16 Oct 2023 12:28:39 +0000
Message-ID: <260915.c1764369879@nixpkgs.nixlore.dev>
In-Reply-To: <260915@nixpkgs.nixlore.dev>
References: <260915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260915#issuecomment-1764369879
X-GitHub-Login: plarpoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you look at the link you have yourself provided you can see with what I have confused myself, it used to be called "current releases" and now it is indeed called "sts". While preview is just what they call as umbrella term every phase before release. Thank you for correcting and updating me on that one!

But yes, having two active LTS versions would indeed be problematic, on that I fully agree with you, odd that they are doing that but that is besides the point.

I still think there are two different issues we should tackle on the dotnet releases.

1) Some packages have no version and some do. Which is inconsistent at least within nixpkgs itself.

2) There is no reliable way to always target the most recent stable version of dotnet without explicitly declaring the specific target version.


If you want to propose something that would tackle both issues I can even update the first post with your idea @eclairevoyant! I am trying to make this thing better so your ideas are as good as mine! 😃
