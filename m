From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 13.2 fails to start
Date: Wed, 18 Jan 2023 07:49:58 +0000
Message-ID: <211117.c1386624496@nixpkgs.nixlore.dev>
In-Reply-To: <211117@nixpkgs.nixlore.dev>
References: <211117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211117#issuecomment-1386624496
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI below is the differences between the `init_13.2.0.0.m` you presented and on my machine:
```
2,4c2,4
< PalettePath -> {FrontEnd`FileName[{$UserBaseDirectory, "Paclets", 
<     "Repository", "PresenterTools-1.9.9", "FrontEnd", "Palettes"}, 
<    "PacletManager" -> True, "Prepend" -> True], 
---
> PalettePath -> {FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3nlls7qr47l\
> y0-mathematica-13.2.0/libexec/Mathematica/SystemFiles/Components/CodeFormatte\
> r/FrontEnd", "Palettes"}, "PacletManager" -> True, "Prepend" -> True], 
6c6
< -13.2.0/libexec/Mathematica/SystemFiles/Components/CodeFormatter/FrontEnd", 
---
> -13.2.0/libexec/Mathematica/SystemFiles/Components/CodeInspector/FrontEnd", 
9c9
< -13.2.0/libexec/Mathematica/SystemFiles/Components/CodeInspector/FrontEnd", 
---
> -13.2.0/libexec/Mathematica/SystemFiles/Components/PresenterTools/FrontEnd", 
16,29c16,17
< 47ly0-mathematica-13.2.0/libexec/Mathematica/SystemFiles/Components/CloudDial\
< ogs/FrontEnd", "StyleSheets"}, "PacletManager" -> True, "Prepend" -> True], 
<   FrontEnd`FileName[{$UserBaseDirectory, "Paclets", "Repository", 
<     "PresenterTools-1.9.9", "FrontEnd", "StyleSheets"}, 
<    "PacletManager" -> True, "Prepend" -> True], 
<   FrontEnd`FileName[{$UserBaseDirectory, "Paclets", "Repository", 
<     "QuestionFramework-1.5.9", "FrontEndStyles", "StyleSheets"}, 
<    "PacletManager" -> True, "Prepend" -> True], 
<   FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathematica\
< -13.2.0/libexec/Mathematica/SystemFiles/Components/WolframAlphaClient/FrontEn\
< d", "StyleSheets"}, "PacletManager" -> True, "Prepend" -> True], 
<   FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathematica\
< -13.2.0/libexec/Mathematica/SystemFiles/Links/DataResource/FrontEnd", 
<     "StyleSheets"}, "PacletManager" -> True, "Prepend" -> True], 
---
> 47ly0-mathematica-13.2.0/libexec/Mathematica/SystemFiles/Links/DataResource/F\
> rontEnd", "StyleSheets"}, "PacletManager" -> True, "Prepend" -> True], 
36a25,27
> -13.2.0/libexec/Mathematica/SystemFiles/Components/CloudDialogs/FrontEnd", 
>     "StyleSheets"}, "PacletManager" -> True, "Prepend" -> True], 
>   FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathematica\
48a40,45
> -13.2.0/libexec/Mathematica/SystemFiles/Components/PresenterTools/FrontEnd", 
>     "StyleSheets"}, "PacletManager" -> True, "Prepend" -> True], 
>   FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathematica\
> -13.2.0/libexec/Mathematica/SystemFiles/Components/QuestionFramework/FrontEnd\
> Styles", "StyleSheets"}, "PacletManager" -> True, "Prepend" -> True], 
>   FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathematica\
51a49,51
> -13.2.0/libexec/Mathematica/SystemFiles/Components/WolframAlphaClient/FrontEn\
> d", "StyleSheets"}, "PacletManager" -> True, "Prepend" -> True], 
>   FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathematica\
66c66
< ca-13.2.0/libexec/Mathematica/SystemFiles/Components/CloudDialogs/FrontEnd", 
---
> ca-13.2.0/libexec/Mathematica/SystemFiles/Links/CloudObject/FrontEnd", 
68,82d67
<     FrontEnd`FileName[{$UserBaseDirectory, "Paclets", "Repository", 
<       "CloudObject-13.2.2", "FrontEnd", "TextResources"}, 
<      "PacletManager" -> True, "Prepend" -> True], 
<     FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathemati\
< ca-13.2.0/libexec/Mathematica/SystemFiles/Components/NotebookToolbar/FrontEnd\
< ", "TextResources"}, "PacletManager" -> True, "Prepend" -> True], 
<     FrontEnd`FileName[{$UserBaseDirectory, "Paclets", "Repository", 
<       "PresenterTools-1.9.9", "FrontEnd", "TextResources"}, 
<      "PacletManager" -> True, "Prepend" -> True], 
<     FrontEnd`FileName[{$UserBaseDirectory, "Paclets", "Repository", 
<       "QuestionFramework-1.5.9", "FrontEnd", "TextResources"}, 
<      "PacletManager" -> True, "Prepend" -> True], 
<     FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathemati\
< ca-13.2.0/libexec/Mathematica/SystemFiles/Components/WolframAlphaClient/Front\
< End", "TextResources"}, "PacletManager" -> True, "Prepend" -> True], 
89a75,77
> ca-13.2.0/libexec/Mathematica/SystemFiles/Components/CloudDialogs/FrontEnd", 
>       "TextResources"}, "PacletManager" -> True, "Prepend" -> True], 
>     FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathemati\
101a90,92
> ca-13.2.0/libexec/Mathematica/SystemFiles/Components/NotebookToolbar/FrontEnd\
> ", "TextResources"}, "PacletManager" -> True, "Prepend" -> True], 
>     FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathemati\
104a96,104
> ca-13.2.0/libexec/Mathematica/SystemFiles/Components/PresenterTools/FrontEnd"\
> , "TextResources"}, "PacletManager" -> True, "Prepend" -> True], 
>     FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathemati\
> ca-13.2.0/libexec/Mathematica/SystemFiles/Components/QuestionFramework/FrontE\
> nd", "TextResources"}, "PacletManager" -> True, "Prepend" -> True], 
>     FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathemati\
> ca-13.2.0/libexec/Mathematica/SystemFiles/Components/WolframAlphaClient/Front\
> End", "TextResources"}, "PacletManager" -> True, "Prepend" -> True], 
>     FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathemati\
114,154c114,154
< ls7qr47ly0-mathematica-13.2.0/libexec/Mathematica/SystemFiles/Components/Clou\
< dDialogs/FrontEnd", "SystemResources"}, "PacletManager" -> True, 
<      "Prepend" -> True], FrontEnd`FileName[{$UserBaseDirectory, "Paclets", 
<       "Repository", "CloudObject-13.2.2", "FrontEnd", "SystemResources"}, 
<      "PacletManager" -> True, "Prepend" -> True], 
<     FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathemati\
< ca-13.2.0/libexec/Mathematica/SystemFiles/Components/NotebookToolbar/FrontEnd\
< ", "SystemResources"}, "PacletManager" -> True, "Prepend" -> True], 
<     FrontEnd`FileName[{$UserBaseDirectory, "Paclets", "Repository", 
<       "PresenterTools-1.9.9", "FrontEnd", "SystemResources"}, 
<      "PacletManager" -> True, "Prepend" -> True], 
<     FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathemati\
< ca-13.2.0/libexec/Mathematica/SystemFiles/Components/WolframAlphaClient/Front\
< End", "SystemResources"}, "PacletManager" -> True, "Prepend" -> True], 
<     FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathemati\
< ca-13.2.0/libexec/Mathematica/SystemFiles/Components/CodeFormatter/FrontEnd", 
<       "SystemResources"}, "PacletManager" -> True, "Prepend" -> True], 
<     FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathemati\
< ca-13.2.0/libexec/Mathematica/SystemFiles/Components/DrawingTools/FrontEnd", 
<       "SystemResources"}, "PacletManager" -> True, "Prepend" -> True], 
<     FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathemati\
< ca-13.2.0/libexec/Mathematica/SystemFiles/Components/FormNotebook/FrontEnd", 
<       "SystemResources"}, "PacletManager" -> True, "Prepend" -> True], 
<     FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathemati\
< ca-13.2.0/libexec/Mathematica/SystemFiles/Components/PredictiveInterface/Fron\
< tEnd", "SystemResources"}, "PacletManager" -> True, "Prepend" -> True], 
<     FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathemati\
< ca-13.2.0/libexec/Mathematica/AddOns/Applications/ChatTools/FrontEnd", 
<       "SystemResources"}, "PacletManager" -> True, "Prepend" -> True], 
<     FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathemati\
< ca-13.2.0/libexec/Mathematica/AddOns/Applications/DocumentationTools/FrontEnd\
< ", "SystemResources"}, "PacletManager" -> True, "Prepend" -> True], 
<     ParentList, FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3nlls7qr47l\
< y0-mathematica-13.2.0/libexec/Mathematica/SystemFiles/Components/BingSearch/F\
< rontEnd", "SystemResources"}, "PacletManager" -> True], 
<     FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathemati\
< ca-13.2.0/libexec/Mathematica/SystemFiles/Components/GoogleCustomSearch/Front\
< End", "SystemResources"}, "PacletManager" -> True], 
<     FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathemati\
< ca-13.2.0/libexec/Mathematica/SystemFiles/Components/GoogleTranslate/FrontEnd\
< ", "SystemResources"}, "PacletManager" -> True], 
---
> ls7qr47ly0-mathematica-13.2.0/libexec/Mathematica/SystemFiles/Links/CloudObje\
> ct/FrontEnd", "SystemResources"}, "PacletManager" -> True, 
>      "Prepend" -> True], FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3n\
> lls7qr47ly0-mathematica-13.2.0/libexec/Mathematica/SystemFiles/Components/Clo\
> udDialogs/FrontEnd", "SystemResources"}, "PacletManager" -> True, 
>      "Prepend" -> True], FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3n\
> lls7qr47ly0-mathematica-13.2.0/libexec/Mathematica/SystemFiles/Components/Cod\
> eFormatter/FrontEnd", "SystemResources"}, "PacletManager" -> True, 
>      "Prepend" -> True], FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3n\
> lls7qr47ly0-mathematica-13.2.0/libexec/Mathematica/SystemFiles/Components/Dra\
> wingTools/FrontEnd", "SystemResources"}, "PacletManager" -> True, 
>      "Prepend" -> True], FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3n\
> lls7qr47ly0-mathematica-13.2.0/libexec/Mathematica/SystemFiles/Components/For\
> mNotebook/FrontEnd", "SystemResources"}, "PacletManager" -> True, 
>      "Prepend" -> True], FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3n\
> lls7qr47ly0-mathematica-13.2.0/libexec/Mathematica/SystemFiles/Components/Not\
> ebookToolbar/FrontEnd", "SystemResources"}, "PacletManager" -> True, 
>      "Prepend" -> True], FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3n\
> lls7qr47ly0-mathematica-13.2.0/libexec/Mathematica/SystemFiles/Components/Pre\
> dictiveInterface/FrontEnd", "SystemResources"}, "PacletManager" -> True, 
>      "Prepend" -> True], FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3n\
> lls7qr47ly0-mathematica-13.2.0/libexec/Mathematica/SystemFiles/Components/Pre\
> senterTools/FrontEnd", "SystemResources"}, "PacletManager" -> True, 
>      "Prepend" -> True], FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3n\
> lls7qr47ly0-mathematica-13.2.0/libexec/Mathematica/SystemFiles/Components/Wol\
> framAlphaClient/FrontEnd", "SystemResources"}, "PacletManager" -> True, 
>      "Prepend" -> True], FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3n\
> lls7qr47ly0-mathematica-13.2.0/libexec/Mathematica/AddOns/Applications/ChatTo\
> ols/FrontEnd", "SystemResources"}, "PacletManager" -> True, 
>      "Prepend" -> True], FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3n\
> lls7qr47ly0-mathematica-13.2.0/libexec/Mathematica/AddOns/Applications/Docume\
> ntationTools/FrontEnd", "SystemResources"}, "PacletManager" -> True, 
>      "Prepend" -> True], ParentList, FrontEnd`FileName[
>      {"/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathematica-13.2.0/libexec\
> /Mathematica/SystemFiles/Components/BingSearch/FrontEnd", "SystemResources"}, 
>      "PacletManager" -> True], FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc\
> 69ax3nlls7qr47ly0-mathematica-13.2.0/libexec/Mathematica/SystemFiles/Componen\
> ts/GoogleCustomSearch/FrontEnd", "SystemResources"}, 
>      "PacletManager" -> True], FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc\
> 69ax3nlls7qr47ly0-mathematica-13.2.0/libexec/Mathematica/SystemFiles/Componen\
> ts/GoogleTranslate/FrontEnd", "SystemResources"}, "PacletManager" -> True], 
168,180c168
< y0-mathematica-13.2.0/libexec/Mathematica/SystemFiles/Components/CloudDialogs\
< /FrontEnd", "SystemResources", "Bitmaps"}, "PacletManager" -> True, 
<      "Prepend" -> True], FrontEnd`FileName[{$UserBaseDirectory, "Paclets", 
<       "Repository", "CloudObject-13.2.2", "FrontEnd", "SystemResources", 
<       "Bitmaps"}, "PacletManager" -> True, "Prepend" -> True], 
<     FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathemati\
< ca-13.2.0/libexec/Mathematica/SystemFiles/Components/NotebookToolbar/FrontEnd\
< ", "SystemResources", "Bitmaps"}, "PacletManager" -> True, 
<      "Prepend" -> True], FrontEnd`FileName[{$UserBaseDirectory, "Paclets", 
<       "Repository", "PresenterTools-1.9.9", "FrontEnd", "SystemResources", 
<       "Bitmaps"}, "PacletManager" -> True, "Prepend" -> True], 
<     FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathemati\
< ca-13.2.0/libexec/Mathematica/SystemFiles/Components/WolframAlphaClient/Front\
---
> y0-mathematica-13.2.0/libexec/Mathematica/SystemFiles/Links/CloudObject/Front\
182a171,173
> lls7qr47ly0-mathematica-13.2.0/libexec/Mathematica/SystemFiles/Components/Clo\
> udDialogs/FrontEnd", "SystemResources", "Bitmaps"}, "PacletManager" -> True, 
>      "Prepend" -> True], FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3n\
191a183,189
> lls7qr47ly0-mathematica-13.2.0/libexec/Mathematica/SystemFiles/Components/Not\
> ebookToolbar/FrontEnd", "SystemResources", "Bitmaps"}, 
>      "PacletManager" -> True, "Prepend" -> True], 
>     FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathemati\
> ca-13.2.0/libexec/Mathematica/SystemFiles/Components/PredictiveInterface/Fron\
> tEnd", "SystemResources", "Bitmaps"}, "PacletManager" -> True, 
>      "Prepend" -> True], FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3n\
193c191
< dictiveInterface/FrontEnd", "SystemResources", "Bitmaps"}, 
---
> senterTools/FrontEnd", "SystemResources", "Bitmaps"}, 
196,197c194,198
< ca-13.2.0/libexec/Mathematica/AddOns/Applications/ChatTools/FrontEnd", 
<       "SystemResources", "Bitmaps"}, "PacletManager" -> True, 
---
> ca-13.2.0/libexec/Mathematica/SystemFiles/Components/WolframAlphaClient/Front\
> End", "SystemResources", "Bitmaps"}, "PacletManager" -> True, 
>      "Prepend" -> True], FrontEnd`FileName[{"/nix/store/4s185wg02szp1wc69ax3n\
> lls7qr47ly0-mathematica-13.2.0/libexec/Mathematica/AddOns/Applications/ChatTo\
> ols/FrontEnd", "SystemResources", "Bitmaps"}, "PacletManager" -> True, 
242,243c243,245
<    {$UserBaseDirectory, "Paclets", "Repository", "SpellingData-1.0.10", 
<     "SpellingDictionaries"}, "PacletManager" -> True]}
---
>    {"/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathematica-13.2.0/libexec/M\
> athematica/SystemFiles/Components/SpellingData/SpellingDictionaries"}, 
>    "PacletManager" -> True]}
```
It's not a huge difference.

On another thought, what will happen if you back up the whole `~/.Mathematica` directory and start Mathematica fresh?
