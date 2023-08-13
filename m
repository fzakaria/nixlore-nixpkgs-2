From: "martinjlowm" <martinjlowm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feat: NoSQL Workbench for DynamoDB
Date: Sun, 13 Aug 2023 13:51:50 +0000
Message-ID: <154802.c1676366502@nixpkgs.nixlore.dev>
In-Reply-To: <154802@nixpkgs.nixlore.dev>
References: <154802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154802#issuecomment-1676366502
X-GitHub-Login: martinjlowm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this contribution is somewhat forgotten(?). I'd just like to point out that the latest release (as of this writing) can be fetched from the following YAML files... aaand we're at `3.7.0` as of late June (AWS' release notes is not yet updated it seems).

```
curl https://nosql-workbench.s3.amazonaws.com/latest.yml
files:
- isAdminRightsRequired: 'true'
  sha512: vJ0rogxdnM8UbJvp/efu562x18B8NF0ANUozO9/VxpPDYiqYTa25Or6SlMPKloZDOizt9sGstl/FJLH4hKCv5w==
  url: NoSQL Workbench-win-3.7.0.exe
path: NoSQL Workbench-win-3.7.0.exe
releaseDate: '2023-06-28T12:58:02.000Z'
sha512: vJ0rogxdnM8UbJvp/efu562x18B8NF0ANUozO9/VxpPDYiqYTa25Or6SlMPKloZDOizt9sGstl/FJLH4hKCv5w==
version: 3.7.0

curl https://nosql-workbench.s3.amazonaws.com/latest-mac.yml
files:
- sha512: LQDL38zQumX5IDwGT2LGvlpHfZykPlP2qfquysnaZtSaAYl1zaWMfRlWDRBmO+lVuaf4qehZsdBVPFOJCLr3+g==
  url: NoSQL Workbench-mac-3.7.0.zip
- sha512: u8AsToGiN9Y5SEbmbIliVokE1JcE2ZsGS11txuW1vJ5v46ure7Z4WbH3CYp7l94w2VQvZ0mjpsSnjdgw/eUGeg==
  url: NoSQL Workbench-mac-3.7.0.dmg
path: NoSQL Workbench-mac-3.7.0.zip
releaseDate: '2023-06-28T12:35:25.000Z'
sha512: LQDL38zQumX5IDwGT2LGvlpHfZykPlP2qfquysnaZtSaAYl1zaWMfRlWDRBmO+lVuaf4qehZsdBVPFOJCLr3+g==
version: 3.7.0

curl https://nosql-workbench.s3.amazonaws.com/latest-linux.yml
version: 3.7.0
files:
  - url: NoSQL Workbench-linux-3.7.0.AppImage
    sha512: Jy4M93jFSwPtREHseG6Qn58X/oPqp5ruZF2LgPJIY2o/EYC81cZekQ+Qg0Cv8oMmJgU8LnzIz5E88e9WCeFTOg==
    size: 88747099
    blockMapSize: 93295
path: NoSQL Workbench-linux-3.7.0.AppImage
sha512: Jy4M93jFSwPtREHseG6Qn58X/oPqp5ruZF2LgPJIY2o/EYC81cZekQ+Qg0Cv8oMmJgU8LnzIz5E88e9WCeFTOg==
releaseDate: '2023-06-27T17:15:19.047Z'
```

Can we extend the derivation with MacOS and Windows support?
