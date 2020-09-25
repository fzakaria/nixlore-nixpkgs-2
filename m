From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] the permissions for the datadog-agent need to be modifiable
Date: Fri, 25 Sep 2020 10:04:24 +0000
Message-ID: <91649.c698843523@nixpkgs.nixlore.dev>
In-Reply-To: <91649@nixpkgs.nixlore.dev>
References: <91649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91649#issuecomment-698843523
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think adding to `SupplementaryGroups` from inside the datadog module, if certain checks requiring it is fine. @maxgitt, WDYT?
