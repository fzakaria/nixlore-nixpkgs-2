From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2020.12.2 -> 2021.1.0 (+entourage)
Date: Thu, 07 Jan 2021 07:09:47 +0000
Message-ID: <108602.r563251361@nixpkgs.nixlore.dev>
In-Reply-To: <108602@nixpkgs.nixlore.dev>
References: <108602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108602#pullrequestreview-563251361
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think one of the other components I have enabled has python keyring as a transitive dependency, so home-assistant runs these tests, but I do not use this feature, and there are no keyring backends installed so the test does not pass. I think we should just disable these tests, the feature is being deprecated in a few months. https://www.home-assistant.io/docs/tools/keyring/.
