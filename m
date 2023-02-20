From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk_7: 7.0.102 -> 7.0.200
Date: Mon, 20 Feb 2023 15:07:02 +0000
Message-ID: <216963.c1437163908@nixpkgs.nixlore.dev>
In-Reply-To: <216963@nixpkgs.nixlore.dev>
References: <216963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216963#issuecomment-1437163908
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Maybe we should consider waiting for the 7.0.201 update due to this breaking change?
> 
> 
> 
> I'd rather not skip the security update though. I see the following options:
> 
> 
> 
> * Update to 7.0.200 (this PR as of now)
> 
> * Update to 7.0.103 - this includes the security update but not the breaking change. It would require a change to the update script since it can't update to this version as of now. And then update to 7.0.201 when that one comes out.
> 
> * Wait for next month's update
> 
> 
> 
> I can attempt option 2 later today.

Maybe better leave the 7.0.200 version, 7.0.103 is a downgrade and may cause problems.
