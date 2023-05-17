From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.zfs.requestEncryptionCredentials is not honored
Date: Wed, 17 May 2023 13:30:08 +0000
Message-ID: <231789.c1551404044@nixpkgs.nixlore.dev>
In-Reply-To: <231789@nixpkgs.nixlore.dev>
References: <231789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231789#issuecomment-1551404044
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the test is correct, because `keys` is actually filtered based on if the dataset is in that particular pool. But I don't believe that the fix for this was backported to 22.11.
