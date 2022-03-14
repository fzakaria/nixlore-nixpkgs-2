From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] multimc: init
Date: Mon, 14 Mar 2022 18:47:03 +0000
Message-ID: <160960.c1067166982@nixpkgs.nixlore.dev>
In-Reply-To: <160960@nixpkgs.nixlore.dev>
References: <160960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160960#issuecomment-1067166982
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimer: I am associated with the PolyMC project. I am only commenting the following for the sake of transparency, and why we chose to not hide our Microsoft client ID. This should not influence adoption of this package into nixpkgs.

@Forkk 

> and we are required by microsoft to keep the MSA ID needed for authentication as hidden as is practical

Microsoft's ToS explicitly differentiates between an `Application ID` and `Access Credentials`. The only thing that needs to be kept secret are those `Access Credentials`. In fact, to verify the use of a domain (domain as in DNS) in an Azure Active Directory application, you need to place said `Application ID` at a predictable (`.well-known`) directory on a web server. [[1]]

Edit: Feel free to mark this as off-topic.

[1]: https://docs.microsoft.com/en-us/legal/microsoft-identity-platform/terms-of-use#3-application-registration
