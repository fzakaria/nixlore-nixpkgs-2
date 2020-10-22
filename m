From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gstreamer: 1.16.2 -> 1.18.0
Date: Thu, 22 Oct 2020 22:07:45 +0000
Message-ID: <99345.c714789272@nixpkgs.nixlore.dev>
In-Reply-To: <99345@nixpkgs.nixlore.dev>
References: <99345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99345#issuecomment-714789272
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding hotdoc, we should remove gtk:

@jtojnar I think I already did that everywhere, removing:

```diff
-    gtk-doc
-    docbook_xsl
-    docbook_xml_dtd_43
```

> We are disabling nvdec & nvenc at the moment; figuring out how to load them at runtime would be painful so let’s go on with it.

Yes, I would like to eventually get that working to be able to encode h264 very efficiently on nvidia, so if you have an idea for it, please share :)

> > * the `gst-editing-services` tarball is now named `gst-editing-services` for consistency (used to be `gstreamer-editing-services` ).
> 
> not packaged.

It is, [pkgs/development/libraries/gstreamer/ges/default.nix](https://github.com/NixOS/nixpkgs/blob/b4349c13a6d0ae0e82269332effe4b6a56572840/pkgs/development/libraries/gstreamer/ges/default.nix). But I have updated it.
